From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/matrix-authentication-service: fail read secret file
Date: Wed, 01 Jul 2026 10:30:26 +0000
Message-ID: <537365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537365
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Currently we can't use `upstream_oauth2.providers.[].client_secret_file` in the config because the file should be readable by a dynamic user.

### Steps to reproduce

use `upstream_oauth2.providers.[].client_secret_file`

### Expected behaviour

mas read the file defined in the config.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

To fix this behavior, I see 4 solutions
1. Do not use dynamic users
    - pros: Simple and straightforward implementation
    - cons: less systemd hardening
    - implementation : 
    ```nix
    systemd.service.matrix-authentication-service.serviceConfig = {
        User=matrix-authentication-service
        Group=matrix-authentication-service
        DynamicUser=false # just remove the line
    };
    users.users.matrix-authentication-service = {
	  isSystemUser = true;
	  group = "matrix-authentication-service";
	};
	users.groups.matrix-authentication-service = { };
  	```
2. Add a preStart script that envsubst the config
	- pros: add templating capability in the config
	- cons: this is not the responsibility of the nix service
	- implementations:
	```nix
	systemd.services.matrix-authentication-service.serviceConfig = {
	ExecStartPre = ''
	  ${pkgs.envsubst}/bin/envsubst \
	    -i ${configFile} -o /run/matrix-authentication-service/config-rendered.yaml
	'';
	ExecStart = ''
	  ${getExe cfg.package} server --config /run/matrix-authentication-service/config-rendered.yaml
	'';
	RuntimeDirectory = "matrix-authentication-service";
	EnvironmentFile = cfg.environmentFiles; # new option, list of paths
	};
	```
3. Add an option extraReadableFiles
	- pros: keep hardening and use systemd features for manager rights + use the same direction as #537261
	- cons: may seems overengeneer
	- implementation:
	```nix
	options.services.matrix-authentication-service.credentials = lib.mkOption {
	  type = lib.types.attrsOf lib.types.str;
	  default = { };
	};
	systemd.matrix-authentication-service.serviceConfig.LoadCredential =
	  (lib.imap0 (i: path: "config-${toString i}:${path}") cfg.extraConfigFiles)
	  ++ (lib.mapAttrsToList (name: path: "${name}:${path}") cfg.credentials);
	  
	# Usage
	services.matrix-authentication-service.credentials."synapse-secret" = "/run/agenix/synapse-shared";
	services.matrix-authentication-service.settings.matrix.secret_file = "%d/synapse-secret";
	```
4. Undocumented env vars
	- pros: clean, straightforward
	- cons: not documented and may not be stable
	- implementation:
	```nix
	serviceConfig.EnvironmentFile = cfg.extraEnvironmentFiles; # new option, list of paths, e.g. agenix output
	```

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260701.d9c052a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260504_53ab7375`
 - nixpkgs: `/nix/store/xds8ng26pnb8kj4r0mnv9d4fpfss4y0r-source`


### Notify maintainers

@Ma27
@NickCao
@flashonfire
@mkoppmann
@skowalak
@teutat3s
@transcaffeine

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537365

From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/clickhouse: allow configuring with Nix attribute set
Date: Tue, 04 Nov 2025 02:18:47 +0000
Message-ID: <458319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458319
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Allow configuring `clickhouse` package with `serverConfig`, `usersConfig` parameters accepting Nix attribute sets.
```
services.clickhouse = {
  enable = true;

   serverConfig = {
     display_name = "hello-from-nixos-module";

     http_port = 8124;
     tcp_port = 9000;
   };
}
```
- If something goes wrong with Nix-to-YAML converter, `extraServerConfig` and `extraUsersConfig` parameters accepting plain text (XML expected) are also provided.
```
services.clickhouse = {
  enable = true;

  extraServerConfig = ''
    <clickhouse>
      <mysql_port>11234</mysql_port>
    </clickhouse>
  '';

  extraUsersConfig = ''
    <clickhouse>
      <users>
        <analyst>
          <profile>default</profile>
          <password>analyst_password</password>
          <quota>default</quota>
          <allow_databases>
            <database>analytics</database>
            <database>logs</database>
          </allow_databases>
        </analyst>
        <readonly_user>
          <profile>readonly</profile>
          <password>readonly_pass</password>
          <quota>default</quota>
          <allow_databases>
            <database>public_data</database>
          </allow_databases>
        </readonly_user>
      </users>
    </clickhouse>
  '';
}
```
Backward compatibility is preserved, embedded config is still placed at `config.xml` and `users.xml` at the root folder. New configuration is picked automatically from `config.d/` and `users.d/`. Notice that configuration files are numbered; before processing, included configuration are sorted to determine overlay priority.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/458319
base-commit: 37e6ac33c04e19f8081b6baa925b8017a0026ac6

From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffyml: init at 1.7.0
Date: Sun, 28 Jun 2026 11:05:07 +0000
Message-ID: <535583.rc3487765065@nixpkgs.nixlore.dev>
In-Reply-To: <535583.patch.511a336703ee@nixpkgs.nixlore.dev>
References: <535583@nixpkgs.nixlore.dev> <535583.patch.511a336703ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535583#discussion_r3487765065
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffyml/package.nix b/pkgs/by-name/di/diffyml/package.nix
> @@ -0,0 +1,50 @@
> +{
> +  lib,
> +  buildGoModule,

```suggestion
  fetchFromGitHub,
  versionCheckHook,
  nix-update-script,
}:

buildGoModule (finalAttrs: {
  pname = "diffyml";
  version = "1.7.0";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "szhekpisov";
    repo = "diffyml";
    tag = "v${finalAttrs.version}";
    hash = "sha256-DIKHvFY/eW3CAF/ojW+D737vFCcZk0peRrSb8I/an9Q=";
  };

  vendorHash = "sha256-QE/EwVzMqUO24ZAl0WBibGx6x0kNo1AUTZtfnQvX50k=";

  # bench/compare and doc/gen-cli-ref are internal dev tools, not user-facing.
  excludedPackages = [
    "bench/compare"
    "doc/gen-cli-ref"
  ];

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${finalAttrs.version}"
    "-X main.commit=v${finalAttrs.version}"
    "-X main.buildDate=1970-01-01"
  ];

  # test/ holds e2e (kind/kubectl) and repo-health suites that need network
  # and external tooling; unsuitable for the sandboxed build.
  preCheck = ''
    rm -rf test
  '';

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };
```

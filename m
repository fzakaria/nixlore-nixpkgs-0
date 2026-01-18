From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: remove superfluous pythonOlder "3.9"
Date: Sun, 18 Jan 2026 18:06:58 +0000
Message-ID: <481332.rc2702610733@nixpkgs.nixlore.dev>
In-Reply-To: <481332.patch.eafc7365fb4e@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev> <481332.patch.eafc7365fb4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332#discussion_r2702610733
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gns3/gui.nix b/pkgs/applications/networking/gns3/gui.nix
> @@ -32,21 +32,16 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  dependencies = with python3Packages; [
> +    distro
> +    jsonschema
> +    psutil
> +    sentry-sdk
> +    setuptools
> +    sip
> +    (pyqt5.override { withWebSockets = true; })

Unrelated to this pull request, but this needs to be put in `overrideScope`.
cc @anthonyroussel

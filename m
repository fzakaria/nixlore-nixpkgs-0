From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: remove superfluous pythonOlder "3.9"
Date: Sun, 18 Jan 2026 19:48:21 +0000
Message-ID: <481332.rc2702676906@nixpkgs.nixlore.dev>
In-Reply-To: <481332.rc2702610733@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev> <481332.rc2702610733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332#discussion_r2702676906
X-GitHub-Login: anthonyroussel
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

@dotlambda Thank you for the feedback, I will open a PR to move pyqt5 to `overrideScope`, and also update the package and migrate it to pkgs/by-name.

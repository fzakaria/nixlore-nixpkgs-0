From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onedrivegui: 1.1.1a -> 1.2.1, modernize, add self as maintainer
Date: Sun, 03 Aug 2025 21:52:48 +0000
Message-ID: <430198.rc2250148861@nixpkgs.nixlore.dev>
In-Reply-To: <430198.patch.63c58039afdc@nixpkgs.nixlore.dev>
References: <430198@nixpkgs.nixlore.dev> <430198.patch.63c58039afdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430198#discussion_r2250148861
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
> @@ -58,7 +64,6 @@ python3Packages.buildPythonApplication rec {
>    dontWrapQtApps = true;
>  
>    doCheck = false; # No tests defined

```suggestion
  doCheck = false; # No tests defined
  # pythonImportsCheck = [ "OneDriveGUI" ]; # requires a display
```

It may be possible to setup xvfb in installCheckPhase, but this is both brittle and not common.

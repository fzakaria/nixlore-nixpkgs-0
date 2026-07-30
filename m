From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywidevine: init at 1.9.0
Date: Thu, 30 Jul 2026 14:39:46 +0000
Message-ID: <547411.rc3683621429@nixpkgs.nixlore.dev>
In-Reply-To: <547411.patch.9c3b10882e67@nixpkgs.nixlore.dev>
References: <547411@nixpkgs.nixlore.dev> <547411.patch.9c3b10882e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547411#discussion_r3683621429
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17119,6 +17121,8 @@ self: super: with self; {
>  
>    pywfa = callPackage ../development/python-modules/pywfa { };
>  
> +  pywidevine = callPackage ../development/python-modules/pywidevine { };

`pywidevine` upstream declares protobuf ^6.33 (<7). In nixpkgs the default `python3Packages.protobuf` is `protobuf7`, so using `pythonRelaxDeps` here masks a real major-version mismatch. Prefer explicitly using `protobuf6` for this package to match upstream constraints and avoid accidental runtime breakage when protobuf 7 changes APIs.

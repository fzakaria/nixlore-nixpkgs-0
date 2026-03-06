From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unoconv: fix patch to remove all LooseVersion calls
Date: Fri, 06 Mar 2026 02:05:59 +0000
Message-ID: <474026.rc2893392339@nixpkgs.nixlore.dev>
In-Reply-To: <474026.patch.98c762fbdf62@nixpkgs.nixlore.dev>
References: <474026@nixpkgs.nixlore.dev> <474026.patch.98c762fbdf62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474026#discussion_r2893392339
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unoconv/0001-Remove-compatibility-fixes-for-very-old-LO-OO.patch b/pkgs/by-name/un/unoconv/0001-Remove-compatibility-fixes-for-very-old-LO-OO.patch
> @@ -31,18 +21,15 @@ index 6aa1bfa..ae2159f 100755
>                   if op.userProfile:
>                       args.append("-env:UserInstallation=file://" + realpath(op.userProfile))
>                   info(2, '%s listener arguments are %s.' % (product.ooName, args))
> -@@ -1287,10 +1283,7 @@ def die(ret, msg=None):

Why's this hunk dropped? If it's reachable it looks like the original code could TypeError on product.ooSetupVersion <= 3.3: (str <= float).

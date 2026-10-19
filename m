From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sip: make wheel ordering deterministic
Date: Mon, 19 Oct 2026 15:51:48 +0000
Message-ID: <575831.rc4315918765@nixpkgs.nixlore.dev>
In-Reply-To: <575831.rc4311032691@nixpkgs.nixlore.dev>
References: <575831@nixpkgs.nixlore.dev> <575831.rc4311032691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575831#discussion_r4315918765
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/deterministic-wheel-order.patch b/pkgs/development/python-modules/sip/deterministic-wheel-order.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/sipbuild/builder.py
> ++++ b/sipbuild/builder.py
> +@@ -200,5 +200,6 @@ class Builder(AbstractBuilder):
> +         with ZipFile(wheel_path, 'w') as zf:
> +-            for dirpath, _, filenames in os.walk('.'):
> +-                for filename in filenames:
> ++            for dirpath, dirnames, filenames in os.walk('.'):
> ++                dirnames.sort()

os.walk defaults to topdown=True which controls subdir traversal order, so modifying dirnames in place by sorting makes it deterministic.

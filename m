From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: don't read all of /nix/store during installation
Date: Sun, 02 Aug 2026 12:14:48 +0000
Message-ID: <548388.rc3698969034@nixpkgs.nixlore.dev>
In-Reply-To: <548388.rc3698784869@nixpkgs.nixlore.dev>
References: <548388@nixpkgs.nixlore.dev> <548388.rc3698784869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548388#discussion_r3698969034
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -1,4 +1,4 @@
> -#!@python3@/bin/python3 -B
> +#!@python3@/bin/python3 -BP

Activation after a rebuild calls something like: `/nix/store/n3g8hsyab3n4l4nn42h7z5423nymxv1s-python3-3.13.14-env/bin/python3 -B /nix/store/272h8d4df6by64ycl3s01bixrcaq5a9a-limine-install.py /run/current-system`

With large numbers of entries in /nix/store this can hang. Here's an example where I hacked up limine-install.py:

```
cp /nix/store/272h8d4df6by64ycl3s01bixrcaq5a9a-limine-install.py limine-install.py

# I went and moved `import sys` towards the top and then added `print(sys.path)` right afterwards
# since it hangs during import
# i.e. the first few lines look like:
#!/nix/store/n3g8hsyab3n4l4nn42h7z5423nymxv1s-python3-3.13.14-env/bin/python3 -B
#
# import sys
# print(sys.path)
nix-store --add-fixed sha256 limine-install.py

sudo /nix/store/n3g8hsyab3n4l4nn42h7z5423nymxv1s-python3-3.13.14-env/bin/python3 -B /nix/store/c8yj5hpvvg93mkvzkxnmsl17wf03vw9c-limine-install.py /run/current-system
# ['/nix/store', '/nix/store/n3g8hsyab3n4l4nn42h7z5423nymxv1s-python3-3.13.14-env/lib/python313.zip', '/nix/store/n3g8hsyab3n4l4nn42h7z5423nymxv1s-python3-3.13.14-env/lib/python3.13', '/nix/store/n3g8hsyab3n4l4nn42h7z5423nymxv1s-python3-3.13.14-env/lib/python3.13/lib-dynload', '/nix/store/n3g8hsyab3n4l4nn42h7z5423nymxv1s-python3-3.13.14-env/lib/python3.13/site-packages']

# adding -P drops /nix/store
```

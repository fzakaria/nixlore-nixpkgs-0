From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopia: 0.22.0 -> 0.22.2
Date: Wed, 26 Nov 2025 17:40:37 +0000
Message-ID: <465038.rc2565943921@nixpkgs.nixlore.dev>
In-Reply-To: <465038.patch.a01032ad99a0@nixpkgs.nixlore.dev>
References: <465038@nixpkgs.nixlore.dev> <465038.patch.a01032ad99a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465038#discussion_r2565943921
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopia/package.nix b/pkgs/by-name/ko/kopia/package.nix

We could work around it like this:

```suggestion
  postPatch = ''
    substituteInPlace internal/mount/mount_posix_webdav_helper_linux.go \
      --replace-fail "/usr/bin/mount" "mount" \
      --replace-fail "/usr/bin/umount" "umount" \
  '';
  
```

Though this only matters if running as root anyways. When running as regular user, it'll fail like this:
```
mount command failed: exit status 32. Cowardly refusing to run with root permissions. Try "sudo mount -t davfs -r http://127.0.0.1:42403 /home/blenderfreaky/test"
```
afaict, WebDAV here is mainly meant for use under Windows

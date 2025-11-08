From: "nofishleft" <nofishleft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceshelf: update 0-unstable-2019-07-03 -> 0-unstable-2025-06-30
Date: Sat, 08 Nov 2025 22:54:37 +0000
Message-ID: <459723.rc2507342826@nixpkgs.nixlore.dev>
In-Reply-To: <459723.rc2507121803@nixpkgs.nixlore.dev>
References: <459723@nixpkgs.nixlore.dev> <459723.rc2507121803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459723#discussion_r2507342826
X-GitHub-Login: nofishleft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/iceshelf/package.nix b/pkgs/by-name/ic/iceshelf/package.nix
> @@ -3,31 +3,34 @@
> [...]
> +    rev = "5380c49e3f7f3df04b61a494b2d94db2f2c65e25";
> +    sha256 = "09bbjlkb9kvsb5hrnm36gcgjw5rwchvyq4dza9jazsf6l5gmj8l6";
>    };
>  
>    propagatedBuildInputs = [
>      git
>      awscli
> +    par2cmdline

Changed them to substitute, and still runs fine

```
[phush@rishaan-nas:~/nix-config]$ iceshelf-inspect /backup/metadata/checksum.json stats
Backups: 2
Files   : 33
Timestamp: 2025-11-09T11:39:54.051901
Last backup: 20251108-223952-b08af
Moved entries: 0

[phush@rishaan-nas:~/nix-config]$ iceshelf --changes ./iceshelf.conf
State loaded, last run was Sun Nov  9 11:39:54 2025 using version [1, 1, 0]
Setting up the prep directory
Checking sources for changes
Processing "paperless" (/storage/paperless/media/documents)
Detected changes:
"/storage/paperless/media/documents/originals/0000012.pdf" is new
"/storage/paperless/media/documents/archive/0000012.pdf" is new
"/storage/paperless/media/documents/thumbnails/0000012.webp" is new
===============
3 files (301K) has changed or been added since last backup, 0 has been deleted

[phush@rishaan-nas:~/nix-config]$ iceshelf ./iceshelf.conf
State loaded, last run was Sun Nov  9 11:39:54 2025 using version [1, 1, 0]
Setting up the prep directory
Checking sources for changes
Processing "paperless" (/storage/paperless/media/documents)
Preparing content for archiving, may take quite a while depending on size
Generating 5% parity information
Signing parity
3 files (301K) gathered, compressed, encrypted, signed and ready to upload as 11 files, total 1M
Saving the new checksum

[phush@rishaan-nas:~/nix-config]$ iceshelf-inspect /backup/metadata/checksum.json stats
Backups: 3
Files   : 36
Timestamp: 2025-11-09T11:45:08.320498
Last backup: 20251108-224501-5b638
Moved entries: 0
```

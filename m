From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: drop, rustdesk-flutter: rename to rustdesk, libsciter: drop
Date: Wed, 28 Oct 2026 00:43:03 +0000
Message-ID: <579827.rc4395778137@nixpkgs.nixlore.dev>
In-Reply-To: <579827.rc4395771930@nixpkgs.nixlore.dev>
References: <579827@nixpkgs.nixlore.dev> <579827.rc4395771930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579827#discussion_r4395778137
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -1,158 +1,274 @@
> [...]
> +  # Then add flutter_test, fake_async, leak_tracker*, vm_service SDK deps manually
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +  gitHashes = lib.importJSON ./git-hashes.json;
> +  # passAsFile is ignored under __structuredAttrs and leaves pubspecLockFilePath empty, so link a writable copy
> +  pubspecLockFilePath = "pubspec.lock.nix";
> +  preConfigure = ''
> +    install -m644 ${./pubspec.lock.json} "$pubspecLockFilePath"
> +  '';

These seem to have originated from the now-removed `sciter` package, and the problem they solve is one that the package itself created.

From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*-oss: update script: make maven dependency list stable
Date: Tue, 20 Jan 2026 22:11:16 +0000
Message-ID: <480804.rc2710251190@nixpkgs.nixlore.dev>
In-Reply-To: <480804.rc2710233826@nixpkgs.nixlore.dev>
References: <480804@nixpkgs.nixlore.dev> <480804.rc2710233826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480804#discussion_r2710251190
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
> @@ -30,7 +31,7 @@ def add_entries(sources, targets, hashes):
>          if path == target["@url"]:
>              raise ValueError(f"Unexpected target path {path}")
>  
> -        hashes.append({"url": url, "hash": artefact["sha256sum"], "path": path})
> +        bisect.insort(hashes, {"url": url, "hash": artefact["sha256sum"], "path": path}, key=lambda e: e["url"])

The list always starts empty, so this shouldn't be an issue. It's always sorted, since insort is used to add all entries.

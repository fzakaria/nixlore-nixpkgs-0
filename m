From: "binyaaminofficial" <binyaaminofficial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Datasets Path Traversal via Unsanitized file_name Metadata
Date: Tue, 28 Jul 2026 02:01:16 +0000
Message-ID: <545682.c5099057783@nixpkgs.nixlore.dev>
In-Reply-To: <545682@nixpkgs.nixlore.dev>
References: <545682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545682#issuecomment-5099057783
X-GitHub-Login: binyaaminofficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue addresses a path traversal security vulnerability (CVE-2026-66007) in the Hugging Face datasets Python package (up to version 5.0.0).
How to Fix
Update the Package:
In Nix: Update your Nix flakes/channels once the patched package is merged, or override python3Packages.datasets in your Nix configuration to include patch commit f989ef9.
In Python / Pip: Upgrade datasets to the latest release containing commit f989ef9 (or version > 5.0.0).
Temporary Mitigation / Workaround:
If you cannot update immediately, avoid running save_to_disk or push_to_hub on untrusted folder-based datasets where the file_name metadata field contains unverified directory paths.

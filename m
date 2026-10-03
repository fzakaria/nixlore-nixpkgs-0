From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 260728-bbde8f452 -> 260919-28c46a116
Date: Sat, 03 Oct 2026 20:41:15 +0000
Message-ID: <565342.rc4174765415@nixpkgs.nixlore.dev>
In-Reply-To: <565342.rc4173957971@nixpkgs.nixlore.dev>
References: <565342@nixpkgs.nixlore.dev> <565342.rc4173957971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565342#discussion_r4174765415
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -395,3 +395,5 @@
>  
>  - The default of [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) changed to `"loose"` to align with upstream systemd.
>    If your environment requires strict reverse path filtering, you must now explicitly configure it with `networking.firewall.checkReversePath = "strict";`.
> +
> +- `services.photoprism` installations which have been running since before version `260919-28c46a116` may want to [migrate their library](https://docs.photoprism.app/user-guide/ai/face-recognition/#upgrading-an-existing-library) to take advantage of the newer face detection and embedding models. This can be done by using the `photoprism-manage` script available in the directory specified by `services.photoprism.storagePath`.

Previously the nixos module would link the script at `service.photoprism.storagePath` instead of adding it to `environment.systemPackages`, but I've added a second commit which fixes that

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 23:19:51 +0000
Message-ID: <543561.rc3618166849@nixpkgs.nixlore.dev>
In-Reply-To: <543561.rc3616772454@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.rc3616772454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3618166849
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch
> @@ -1,30 +1,113 @@
> -diff --git a/extension.js b/extension.js

The issue is that in JavaScript, static imports are resolved first before evaluating the module bodies so the import will fail before the repository path is updated. One way to fix that is creating a separate module file, import it first, and update the path there ([example](https://github.com/NixOS/nixpkgs/blob/781b33addf8458a563730449bc3810758f6df6f9/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch#L14-L32)).

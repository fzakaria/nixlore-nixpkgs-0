From: "goremil" <goremil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window is empty
Date: Fri, 30 Oct 2026 22:41:13 +0000
Message-ID: <578970.c6535028489@nixpkgs.nixlore.dev>
In-Reply-To: <578970@nixpkgs.nixlore.dev>
References: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970#issuecomment-6535028489
X-GitHub-Login: goremil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to my comment above: the Electron 42 override isn't needed. Confirming the stale-cache explanation from @paultristanwagner.

On 3ec6363 (x86_64-linux, Plasma on Wayland, NVIDIA), I removed
`~/.config/obsidian/{Cache,Code Cache,GPUCache}`, and the default
`pkgs.obsidian` (1.14.5 on `electron_43` 43.8.3) now renders normally. Startup logs no `defineProperty` / `webFrame` errors, and I've dropped the override.

So the profile left behind by Electron 43.7.x is what breaks 43.8.3, not 43.8.3 itself. Clearing those caches is enough, with no need to pin `electron_42` or `electron_43-bin`.

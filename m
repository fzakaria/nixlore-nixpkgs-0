From: "Kahnix" <Kahnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Tue, 20 Oct 2026 10:58:08 +0000
Message-ID: <547255.c6289327207@nixpkgs.nixlore.dev>
In-Reply-To: <547255@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#issuecomment-6289327207
X-GitHub-Login: Kahnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested a similar package (uses the same approach as this submission) at 0.1.8 on NixOS unstable (Hyprland, Firefox):

- Web login works. The `rshub://` handoff to the running instance works and I didn't need to refresh the MIME database. My first attempt hung because Firefox's one-time "open with Jagex Launcher" prompt wasn't approved. After allowing it, login completed.
- RuneLite launches and gets in game via the nested AppImage with `APPIMAGE_EXTRACT_AND_RUN=1`.
- Starts with `programs.appimage.binfmt = true`: the nested AppImage is routed to appimage-run inside the FHS env and RuneLite starts.

Happy to test further changes.

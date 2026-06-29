From: "Brensom" <Brensom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge-bin: package is not self-contained, breaking non-Steam usage
Date: Mon, 29 Jun 2026 07:42:45 +0000
Message-ID: <536380.c4830107395@nixpkgs.nixlore.dev>
In-Reply-To: <536380@nixpkgs.nixlore.dev>
References: <536380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536380#issuecomment-4830107395
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gliczy @Shawn8901 Thanks for the clarification and for maintaining the package. You're absolutely right — `proton-ge-bin` is indeed Steam-only by design.

For future NixOS users who stumble upon this issue while trying to run non-Steam games from the terminal, here's the working approach:

### Working Solutions for Non-Steam Proton on NixOS

1. **Do NOT use `proton-ge-bin` from nixpkgs for terminal launches.**
2. Download GE-Proton manually from [GitHub releases](https://github.com/GloriousEggroll/proton-ge-custom/releases) and extract it to `~/.local/share/Steam/compatibilitytools.d/`.
3. Install `umu-launcher` via `environment.systemPackages` (NOT `nix-shell`).
4. Launch games using:
   ```bash
   GAMEID=umu-<gameid> PROTONPATH=~/.local/share/Steam/compatibilitytools.d/GE-Proton11-1 umu-run ./game.exe
   ```
### Alternative Solutions

- **Faugus Launcher** (`faugus-launcher` in nixpkgs) — uses UMU under the hood with proper NixOS integration, has built-in Proton Manager
- **Heroic Games Launcher** (`heroic` in nixpkgs) — native UMU integration, works out-of-the-box for non-Steam games

From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: Correct desktop item name and startupWMClass
Date: Thu, 26 Nov 2026 11:48:39 +0000
Message-ID: <583488.c7191194772@nixpkgs.nixlore.dev>
In-Reply-To: <583488@nixpkgs.nixlore.dev>
References: <583488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583488#issuecomment-7191194772
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: pingdotgg/t3code#31405 is still open, and T3 Code v0.1.12 still writes the hidden `~/.local/share/applications/com.t3tools.T3Code.desktop` (`NoDisplay=true`) on every launch. Thus, with this rename, T3 Code disappears from application menus after the first launch. Until #31405 is in a release, the package must keep the `t3code.desktop` name and use `startupWMClass = "com.t3tools.T3Code"`. The `mimeTypes` part is safe to merge now.

We do this in [OSSystems/t3code-nix](https://github.com/OSSystems/t3code-nix), a flake that we maintain. It packages T3 Code from the nixpkgs derivation with the changes of the open PRs here (#589125, #582335, #575673, #555921), and has a NixOS module for multi-user hosts.

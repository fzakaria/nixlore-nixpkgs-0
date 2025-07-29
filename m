From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.esbenp.prettier-vscode: don't block local module
Date: Tue, 29 Jul 2025 12:57:43 +0000
Message-ID: <429239.c3132425091@nixpkgs.nixlore.dev>
In-Reply-To: <429239@nixpkgs.nixlore.dev>
References: <429239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429239#issuecomment-3132425091
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right that this extension bundles its own version (like many other extensions) of Prettier, and in many environments, that might be sufficient. However, on NixOS, precompiled binaries included in extensions often don’t work out of the box because NixOS doesn't follow the standard FHS. That’s actually the main reason why we typically patch extensions to use binaries provided by Nix instead of the ones bundled upstream.

The goal in `nixpkgs` is to ensure "things Just Work™" reproducibly and without relying on the system environment. If the extension works with its own binary and we don't need to override it for compatibility reasons, then this change might be unnecessary, but I seriously doubt it. But if we do need to override it (because of NixOS's FHS constraints), we typically do so explicitly and **in an explicit and controlled way**.

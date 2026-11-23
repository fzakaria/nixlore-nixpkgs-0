From: "lov3g00d" <lov3g00d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Mon, 23 Nov 2026 00:24:33 +0000
Message-ID: <589626.c7088324552@nixpkgs.nixlore.dev>
In-Reply-To: <589626@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#issuecomment-7088324552
X-GitHub-Login: lov3g00d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and ran this on x86_64-linux (NixOS unstable, Umbriel session with Noctalia) at 28c25d1.

- Builds cleanly in the sandbox.
- The binary starts and browsing works. All shared libraries resolve.
- The desktop entry, the FileChooser portal file and both D-Bus service files are installed and point at the store path.

Two small things:

- Nit: most packages write `mainProgram` as a literal (`"luciole"`); fine either way.
- Since this tracks an unstable snapshot, a `passthru.updateScript = unstableGitUpdater { };` would let the bot keep it current.

Neither blocks it from working. Closure is about 1.3 GiB, mostly ffmpeg and the preview tools pulled in by the wrapper, which seems expected for what it does.

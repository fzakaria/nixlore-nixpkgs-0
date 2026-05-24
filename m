From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sun, 24 May 2026 09:31:57 +0000
Message-ID: <523246.c4527975333@nixpkgs.nixlore.dev>
In-Reply-To: <523246@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#issuecomment-4527975333
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for the detailed feedback, @drupol! I've implemented all of your suggestions:

- Switched to `fetchzip` and removed the manual `unpackPhase`.
- Simplified the `installPhase` using a single `install` command.
- Renamed the binary to `agy` (and updated `mainProgram`). I initially hesitated on renaming, but after checking, I realized this is necessary to avoid a direct filename collision with the existing `pkgs.antigravity` (the GUI app) which also provides an `antigravity` binary.
- Cleaned up the `meta` block and `nativeBuildInputs`.
- Enabled `__structuredAttrs = true;` to satisfy the Nixpkgs policy (NPV-166).

I'm still very much learning the Nixpkgs conventions, so I truly appreciate your patience and guidance in helping me get this right!

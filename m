From: "Jingles52" <Jingles52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.221.5 -> 0.222.2
Date: Sat, 07 Feb 2026 23:09:41 +0000
Message-ID: <487011.c3865722913@nixpkgs.nixlore.dev>
In-Reply-To: <487011@nixpkgs.nixlore.dev>
References: <487011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487011#issuecomment-3865722913
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not related to this bump, but I think the remote server binary is named incorrectly. From what I can tell `nixpkgs#zed-editor.remote_server` creates a binary named `zed-remote-server-stable-0.221.5`, which is symlinked under `~/.zed_server`. The client looks for `zed-remote-server-stable-0.221.5+stable`, doesn't find it, and uploads a binary instead.

Does anyone else see this behavior? If so, the fix would be to simply append `+stable` on line 287. I can also make a separate bug/PR if necessary.

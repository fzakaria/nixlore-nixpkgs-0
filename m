From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Mon, 24 Aug 2026 10:55:13 +0000
Message-ID: <553430.c5394227069@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5394227069
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does finix use instead of elogind/eudev then? Static device nodes?

`finix` supports `mdev`, `mdevd`, `keventd`, and `gardendevd` as possible device managers, all of which have at least several users. and of course `eudev`.

`finix` supports `elogind` for seat/session management, which can integrate with either `eudev` or `gardendevd` to automatically grant access to devices. `finix` supports `sessiond` for session management, which can integrate with any of the above device managers to grant access to devices. `finix` supports `seatd` for seat management, which works well in combination with `sessiond` or on its own. `finix` also runs perfectly fine without any `session` manager like `elogind`, where users can grant themselves the access they need by adding themselves to any groups they need, like `input`, `video`, `audio`, etc... and simply relying on `seatd` for seat management.

`finix` does not currently support static device nodes and i am not aware of anyone working on that. i don't believe there is any interest in that :sweat_smile:

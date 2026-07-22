From: "julian1" <julian1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1 fix sheetmetal workbench addon
Date: Wed, 22 Jul 2026 03:50:50 +0000
Message-ID: <508506.c5041650742@nixpkgs.nixlore.dev>
In-Reply-To: <508506@nixpkgs.nixlore.dev>
References: <508506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508506#issuecomment-5041650742
X-GitHub-Login: julian1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit fixes a Nixos package regression for Freecad.
The regression on Nixos' side occured when the package was refactored/rewritten - to support the first major release of Freecad (v1.1 and perhaps 1.0, I dont remember now).
The code merely reinstates a one line python library dependency (for pythonx) that was removed.

It is speculated that the code was removed accidentally at the time of the refactor/update.
This is because the broken functionality is not triggered - and not noticeable - unless/except if the user/tester specifically attempts to install or use the plugin.

Freecad developers expect users to use the provided Freecad GUI plugin manager to add dependencies like this.
But this approach does not work in Nixos due to familiar python dependency and path issues.
These remarks restate and cover old and well-trodden ground.

The commit message references the Freecad version (v1.1) because that is when the Nixos code regression took place with previous versions.

From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: patch imports for langchain v1
Date: Fri, 21 Nov 2025 20:59:04 +0000
Message-ID: <463538.c3564572168@nixpkgs.nixlore.dev>
In-Reply-To: <463538@nixpkgs.nixlore.dev>
References: <463538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463538#issuecomment-3564572168
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem isn't that the package doesn't _build_ on `master`, it is that open-webui crashes at _runtime_. `open-webui.passthru.tests` (a NixOS test) failing is a symptom of that.

True. The ZHF reference and label should come off as this didn't show up as a Hydra failure. (I know it sounds pedantic; it's a technicality that other reviewers will notice and ask you to fix.)

Re: Renaming this PR to reference `open-webui.tests`, that's a good question and your title is correct as is. You may want to amend the description to describe the source of the breakage (`backend/open_webui/retrieval/utils.py` depending on obsolete langchain internals, which causes both the a crash at runtime and the passthru tests to fail).

If it weren't for the runtime crash, you'd reference `.tests`. But because of the runtime crash, you're correct.

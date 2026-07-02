From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: defer boot file garbage collection
Date: Thu, 02 Jul 2026 03:45:50 +0000
Message-ID: <531008.c4861996237@nixpkgs.nixlore.dev>
In-Reply-To: <531008@nixpkgs.nixlore.dev>
References: <531008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531008#issuecomment-4861996237
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, ideally we would go through a loop that tries to add as many new generations as there's space for before pruning one generation and then repeating. i.e. The loop's main goal would be to add generations, and when it has no space it will remove generations only until it can do some more adding. That way we constantly max out the number of still-present generations before the last bits of pruning, meaning an interruption mid-way leaves the maximum number of potentially still-working boot entries. It would also prioritize the newest generations to add first, so that the one the user is switching to is the most likely one to make it to the boot menu.

What we certainly *cannot* do is just move the pruning after the adding and call it done.

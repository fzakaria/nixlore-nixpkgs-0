From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {maintainers,lib}/upgradeGroups: init
Date: Sat, 10 Oct 2026 11:50:26 +0000
Message-ID: <572185.c6097192011@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185#issuecomment-6097192011
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an idea, because adding a meta attribute comes at permanent eval costs. How about inversing the logic, making the update bot or an intermediary itself hold such update groups information, requiring the package maintainer to register the packages that need to be updated together, instead of the package carrying it. That allows us to move the cost from package evaluation - a cost that every downstream user has to carry for every package - into ci-cost.

moving it to passthru would also avoid the permanent cost

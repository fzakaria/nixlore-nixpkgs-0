From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {maintainers,lib}/upgradeGroups: init
Date: Fri, 09 Oct 2026 20:05:49 +0000
Message-ID: <572185.c6088380705@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185#issuecomment-6088380705
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that the normal pattern for a `<package>`/`<package>Full` split is that you have `<package>Full` be an `.override` or `.overrideAttrs` of `<package>` and either mark it as `# nixpkgs-update: no auto update` or explicitly remove `passthru.updateScript`, which causes them to be updated in sync by definition. I'm not sure how this mechanism helps with that? Regardless, `meta.position` has to be manually overridden anyway.

Anonymous package groups are an interesting idea that I considered, but part of the problem is that there's not any good way to easily specify what the PR title should be in such an instance.

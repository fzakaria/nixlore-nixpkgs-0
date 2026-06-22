From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Mon, 22 Jun 2026 10:07:06 +0000
Message-ID: <527061.c4767154326@nixpkgs.nixlore.dev>
In-Reply-To: <527061@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#issuecomment-4767154326
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst what do you mean by "fully fix the issue"? As far as I understand your first comment, downstream packages need to have their FOD hashes recalculated once in order to incorporate the new defaultPluginsRepository. This is because previously default plugin versions where downloaded and added to the dependency FOD. After this change they are supplied by the defaultPluginsRepository, so will not be downloaded by the dependency FOD and thus not end up being part of the hash. If we recompute hashed once as part of this PR, we should be safe. Or am I missing something?

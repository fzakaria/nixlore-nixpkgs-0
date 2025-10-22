From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: reindex VectorChord indices
Date: Wed, 22 Oct 2025 17:54:33 +0000
Message-ID: <454606.r3366870584@nixpkgs.nixlore.dev>
In-Reply-To: <454606@nixpkgs.nixlore.dev>
References: <454606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454606#pullrequestreview-3366870584
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See related discussion: https://github.com/NixOS/nixpkgs/pull/436031#issuecomment-3433348272

Could we somehow read the current version using `select installed_version from pg_available_extensions where name = 'vchord';` and then do this when that happens?
Perhaps by making a call before/after and comparing the version using bash? Ideally we'd do this directly in psql, but not sure if it's possible.

This wouldn't "fix" the issue for users that already updated tho

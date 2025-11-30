From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchnextcloudapp: allow convenient filtering in allowNonSourcePredicate
Date: Sun, 30 Nov 2025 17:32:01 +0000
Message-ID: <463347.r3521860011@nixpkgs.nixlore.dev>
In-Reply-To: <463347@nixpkgs.nixlore.dev>
References: <463347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463347#pullrequestreview-3521860011
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the way we do it now by having unprefixed app names is somewhat awkward since it's technically ambiguous now (which isn't a technical issue per se, but still a source for confusion IMHO).

Looking back at this, I wonder if we shouldn't just introduce `pname` to this fetcher with a default being `"nextcloud-app-${appName}` as argument for the fetcher and `name` to `${pname}-${version}`. While we could probably get away with only pname/version, this probably makes sense for backwards compatibility.

Or are the backwards-compat related concerns against doing so?

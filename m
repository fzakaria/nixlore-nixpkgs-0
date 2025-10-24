From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: reindex VectorChord indexes on update
Date: Fri, 24 Oct 2025 18:09:12 +0000
Message-ID: <455315.r3378170716@nixpkgs.nixlore.dev>
In-Reply-To: <455315@nixpkgs.nixlore.dev>
References: <455315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455315#pullrequestreview-3378170716
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've "tested" this by running the existing tests for Immich.

The standard test expectedly shows
```
machine # [   15.598561] postgres[959]: [959] ERROR:  relation "face_index" does not exist
machine # [   15.599554] postgres[959]: [959] STATEMENT:  REINDEX INDEX face_index;
machine # [   15.600600] postgres[959]: [959] ERROR:  relation "clip_index" does not exist
machine # [   15.601503] postgres[959]: [959] STATEMENT:  REINDEX INDEX clip_index;
```

but still succeeds. Perhaps we should skip reindexing if `:vchord_version_before` is empty?

As for the vectorchord-migration test, it also works as expected:
- when only vecto.rs is installed, nothing happens
- on the first migration, the reindex statement is run
- on the second startup with vectorchord, nothing happens again

I haven't tested a proper version bump of vectorchord

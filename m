From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neo4j: Browser Web UI no longer work
Date: Fri, 13 Mar 2026 09:03:01 +0000
Message-ID: <499292.c4053700409@nixpkgs.nixlore.dev>
In-Reply-To: <499292@nixpkgs.nixlore.dev>
References: <499292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499292#issuecomment-4053700409
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised that it's not the package that's causing the problem, but rather `services.neo4j`, which is no longer working because the `web` folder is missing from `NEO4J_HOME`.

I think it comes from here:

https://github.com/neo4j/neo4j/blob/fffb2f6c89872befaeddb81aa72fbc973c291f51/community/community-it/community-it/src/test/java/org/neo4j/server/ZippedBrowserIT.java#L126-L134

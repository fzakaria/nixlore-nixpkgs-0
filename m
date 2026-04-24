From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Fri, 24 Apr 2026 16:11:48 +0000
Message-ID: <442904.c4314612003@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-4314612003
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How likely is this to be an attack vector though?

Well, any user can put anything in the nix-store with any name, but I think it's probably not really the biggest hole anyways.

You will likely need to allow nix itself, and tools (like curl) in the derivation graph to connect to all kinds of servers, many of which won't be neatly isolated by domain to only do that one task, so exfiltrating data is probably pretty simple.

It seems to be pretty state-heavy, but I haven't actually checked anything out there, I was kindf hoping for something closer to what littlesnitch has done by just making all the rules a text file, then maybe you could parse your derivation graph, somehow and populate it.

It would be big challenge for dubious gain though

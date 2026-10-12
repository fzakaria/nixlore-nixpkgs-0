From: "tasokait" <tasokait@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spoutwire: init at 0.4.5, pipedflow: init at 0.3.2
Date: Mon, 12 Oct 2026 18:09:29 +0000
Message-ID: <509289.c6129899847@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289#issuecomment-6129899847
X-GitHub-Login: tasokait
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liquidnya yes, actually it works better than you described, the way that I have arranged the enhanced compile codes of spout2pw in  https://github.com/tasokait/proton-ge-spout2pw-fixes
in a way that it would replace wine's server_protocol.h that spout2pw compiles,
with whatever wine's server_protocol.h that specific proton is compiling with after the wine patches, so no matter which specific proton 11 build it is included in, it would match the protocol version and works.

I would like to add another thing, recently I have merged a code developed by @konsti219 , that the makes the compatibility with Wine 11, wider across the board, but also increases startup time due to file walking, I suggest this patch to be pulled out when including into proton build just in case of having faster startup time, the fallback of this patch failing is the old wine server protocol version matching, so in case if it didn't worked, the result would be the same.

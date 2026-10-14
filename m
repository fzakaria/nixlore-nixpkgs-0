From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfarranger: fix startup with inherited Python environments
Date: Wed, 14 Oct 2026 07:15:01 +0000
Message-ID: <573552.c6163014760@nixpkgs.nixlore.dev>
In-Reply-To: <573552@nixpkgs.nixlore.dev>
References: <573552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573552#issuecomment-6163014760
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This leads me to think that it is the responsibility of the caller not to pollute PYTHONPATH

I am not sure about this. To me a sudden break of this tool under my python env was unexpected.  
When I ran `pdfarranger` I did not know it was written in python (and never wanted to think about it).  

Though I  do not have strong opinion about this.  
My personal understanding is that tools can break on weird `HOME`, `LD_LIBRARY_PATH`s (and other sibling variables), or on tool-specific vars (a hypothetical `PDFARRANGER_SOME_VAR` for example).  
So there are lots of vars which caller should control, maybe `PYTHONPATH` should be just one of them...

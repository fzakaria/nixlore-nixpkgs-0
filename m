From: "Adarsh-Me" <Adarsh-Me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: nav files need a stable id
Date: Mon, 21 Sep 2026 11:00:20 +0000
Message-ID: <564615.c5759414368@nixpkgs.nixlore.dev>
In-Reply-To: <564615@nixpkgs.nixlore.dev>
References: <564615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564615#issuecomment-5759414368
X-GitHub-Login: Adarsh-Me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> [@Adarsh-Me](https://github.com/Adarsh-Me) Tell me what the env command returns

Yeah I checked it too and I couldnt find any env command in the pipeline From what I understood the main issue is that nrd handles id for groups but ignores it for file leaves So I think ConfigLeaf should get an id and we can reuse the same id for the nav entry the h1 anchor and the open target I also noticed the two places creating leaves without ids include to nav py and the generated module chapters
The module chapters are a bit tricky since they come from config meta doc and dont have a heading available when nav json is created
So Im not sure yet if those should get an id from id prefix or get the stable id later from the module system
For the actual change I think we can update ConfigLeaf the renderer and the config help add a test and then update both generators

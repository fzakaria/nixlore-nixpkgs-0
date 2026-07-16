From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown: refactor dependencies
Date: Thu, 16 Jul 2026 23:25:30 +0000
Message-ID: <522839.c4997444987@nixpkgs.nixlore.dev>
In-Reply-To: <522839@nixpkgs.nixlore.dev>
References: <522839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522839#issuecomment-4997444987
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, 

Apologies for the radio silence, the past couple of weeks have been busier at work. I appreciate your time on evaluating this PR. 

I think @mdaniels5757 and @uninsane identified some issues with the testing. In particular markitdown seems to rely on all optional-deps for its tests. I don't understand _how_ nixpkgs-review was not showing me this at the time. The bigger issue I have at the moment is that nixpkgs-review seems to crash when I run it in a container (works fine native on Mac), and I am also out of GH Action minutes.

Nontehless, I think I have resolved this, at least a direct build of the packages succeeds:
```
nix build -L --no-link \
  .#python313Packages.markitdown \
  .#python314Packages.markitdown \
  .#markitdown-mcp \
  .#alpaca \
  .#convertx
  ```

On the note of optional-deps, the docs (`doc/languages-frameworks/python.section.md:2082`) seem to support making use of optional dependencies as provided by the upstream package, and that downstream dependencies should then pick the optional packages they need.

Regarding becoming a maintainer, unfortunately I am not involved with the development of this package, and also no longer use it. I used it temporarily for a project, to convert from PDF to MD, and was annoyed that somehow it was pulling speech recognition software as a dependency. 

Now that these issues seem resolved, I'd appreciate if you could verify on your side, in particular with nixpkgs-review if it works for you, and review the changes. Thanks!

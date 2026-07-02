From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-fontconfig: fix build issue with dejavu
Date: Thu, 02 Jul 2026 09:48:56 +0000
Message-ID: <525462.c4864399953@nixpkgs.nixlore.dev>
In-Reply-To: <525462@nixpkgs.nixlore.dev>
References: <525462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525462#issuecomment-4864399953
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

slowly getting to the root of it. (learning to use breakpointhook in the meantime, which is a huge personal win for me!!!)

the output from fontconfig.query(family='dejavu serif', lang='en') 

### Alma
['/usr/share/fonts/dejavu/DejaVuSerifCondensed.ttf', '/usr/share/fonts/dejavu/DejaVuSerif-Italic.ttf', '/usr/share/fonts/dejavu/DejaVuSerif.ttf', '/usr/share/fonts/dejavu/DejaVuSerif-Bold.ttf', '/usr/share/fonts/dejavu/DejaVuSerifCondensed-Italic.ttf', '/usr/share/fonts/dejavu/DejaVuSerifCondensed-BoldItalic.ttf', '/usr/share/fonts/dejavu/DejaVuSerifCondensed-Bold.ttf', '/usr/share/fonts/dejavu/DejaVuSerif-BoldItalic.ttf']

### Nixpkgs/NixOS (stock without my proposed fix)
['/nix/store/37c8di1dc9zp4xfb1pzqdg1gbpbkniw5-dejavu-fonts-2.37/share/fonts/truetype/DejaVuSerif-BoldItalic.ttf', '/nix/store/37c8di1dc9zp4xfb1pzqdg1gbpbkniw5-dejavu-fonts-2.37/share/fonts/truetype/DejaVuSerifCondensed.ttf', '/nix/store/37c8di1dc9zp4xfb1pzqdg1gbpbkniw5-dejavu-fonts-2.37/share/fonts/truetype/DejaVuSerif.ttf', '/nix/store/37c8di1dc9zp4xfb1pzqdg1gbpbkniw5-dejavu-fonts-2.37/share/fonts/truetype/DejaVuSerifCondensed-Bold.ttf', '/nix/store/37c8di1dc9zp4xfb1pzqdg1gbpbkniw5-dejavu-fonts-2.37/share/fonts/truetype/DejaVuSerifCondensed-BoldItalic.ttf', '/nix/store/37c8di1dc9zp4xfb1pzqdg1gbpbkniw5-dejavu-fonts-2.37/share/fonts/truetype/DejaVuSerif-Italic.ttf', '/nix/store/37c8di1dc9zp4xfb1pzqdg1gbpbkniw5-dejavu-fonts-2.37/share/fonts/truetype/DejaVuSerifCondensed-Italic.ttf', '/nix/store/37c8di1dc9zp4xfb1pzqdg1gbpbkniw5-dejavu-fonts-2.37/share/fonts/truetype/DejaVuSerif-Bold.ttf']

I cannot explain why `DejaVuSerifCondensed`  does not comes first in NixOS but does on Alma (seemingly the correct behaviour). 
I cannot explain why Hydra can and sometimes cannot build it. 

I still don't know if it is better to fix it in NixOS or upstream, I let it to code reviewers to weight in. 

@Aleksanaa, you reviewed the previous PR for python-fontconfig. Maybe you could weigh in?

From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: use structuredAttrs instead of passAsFile
Date: Wed, 13 May 2026 16:17:20 +0000
Message-ID: <498928.c4443078195@nixpkgs.nixlore.dev>
In-Reply-To: <498928@nixpkgs.nixlore.dev>
References: <498928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498928#issuecomment-4443078195
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also getting a similar error when generating firewalld zones (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/firewalld/zone.nix) on staging-next
```
firewalld-zone-trusted.xml> structuredAttrs is enabled
firewalld-zone-trusted.xml> Traceback (most recent call last):
firewalld-zone-trusted.xml>   File "/nix/store/q3r2nya75s8myfgxri4ylwnv5c808an9-pythonGen", line 5, in <module>
firewalld-zone-trusted.xml>     with open(os.environ["valuePath"], "r") as f:
firewalld-zone-trusted.xml>               ~~~~~~~~~~^^^^^^^^^^^^^
firewalld-zone-trusted.xml>   File "<frozen os>", line 717, in __getitem__
firewalld-zone-trusted.xml> KeyError: 'valuePath'
error: builder for '/nix/store/w3w6bj657wprl06p6m16f2ry2mdv4brg-firewalld-zone-trusted.xml.drv' failed with exit code 1;
       last 7 log lines:
       > structuredAttrs is enabled
       > Traceback (most recent call last):
       >   File "/nix/store/q3r2nya75s8myfgxri4ylwnv5c808an9-pythonGen", line 5, in <module>
       >     with open(os.environ["valuePath"], "r") as f:
       >               ~~~~~~~~~~^^^^^^^^^^^^^
       >   File "<frozen os>", line 717, in __getitem__
       > KeyError: 'valuePath'
       For full logs, run:
             nix log /nix/store/w3w6bj657wprl06p6m16f2ry2mdv4brg-firewalld-zone-trusted.xml.drv
```
I still haven't confirmed it's caused by this PR specifically.

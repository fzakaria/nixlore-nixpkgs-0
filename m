From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Sun, 01 Feb 2026 23:36:49 +0000
Message-ID: <486070.c3832285983@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#issuecomment-3832285983
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this one: [CadQuery/cadquery#1786](https://github.com/CadQuery/cadquery/pull/1786)

Oh, I understand now! Yeah, I tested that.

  Test script
```
#! /usr/bin/env nix-shell
#! nix-shell -I nixpkgs=. -i "python3 -I" -p "python3.withPackages(p: with p; [ cadquery ])"
from cadquery.fig import Figure
from cadquery.func import sphere, torus
from time import sleep

# this starts a server and opens a browser tab
fig = Figure()

sleep(5)

# we can use show, the API is fluent
fig.show(torus(10, 2), color='violet').show(sphere(5))

sleep(5)

# zoom to fit
fig.fit()

sleep(5)

# clear
fig.clear()

sleep(5)
```
https://github.com/user-attachments/assets/c2fcac6c-35e1-48c3-8097-ccf6fb73351b

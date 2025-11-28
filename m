From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.splinter: fix build with lxml 6
Date: Fri, 28 Nov 2025 18:21:22 +0000
Message-ID: <465719.c3590088291@nixpkgs.nixlore.dev>
In-Reply-To: <465719@nixpkgs.nixlore.dev>
References: <465719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465719#issuecomment-3590088291
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lmxl 6 seems to be the culprit.

The tests fail because something like `lxml.html.fromstring("BAR!").xpath("//body")` doesn't find a `<body>` element anymore.

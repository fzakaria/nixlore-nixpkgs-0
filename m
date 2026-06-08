From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stirling-pdf: Proprietary features and login seem to be enabled
Date: Mon, 08 Jun 2026 09:39:28 +0000
Message-ID: <515792.c4647436729@nixpkgs.nixlore.dev>
In-Reply-To: <515792@nixpkgs.nixlore.dev>
References: <515792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515792#issuecomment-4647436729
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some more info btw! We've been using additional (proprietary) features in this module since at least 2026-05-09, as per my journalctl logs:
```console
$ journalctl -u stirling-pdf.service | grep Additional
May 09 12:14:17 nixos-main Stirling-PDF[1131]: 12:14:17.021 [main] INFO  s.software.SPDF.SPDFApplication - Additional features in jar
...
Jun 08 11:47:13 nixos-main Stirling-PDF[24446]: 11:47:13.791 [main] INFO  s.software.SPDF.SPDFApplication - Additional features in jar
```

This is the second line the service prints to the log once it starts.

Using the override, I get this now:)
```console
$ journalctl -u stirling-pdf.service | grep additional
Jun 08 12:15:45 nixos-main Stirling-PDF[33543]: 12:15:45.711 [main] INFO  s.software.SPDF.SPDFApplication - Without additional features in jar
```

Thus, ever since stirling added the proprietary code in the package, nixpkgs has been building the service on the proprietary code.

My suggestion is:
1. Create 2 packages (which both will be built by hydra); one using the open source code `stirling-pdf` with `license = lib.licenses.mit;`, one with the closed source blobs `stirling-pdf-unfree` with `license = lib.licenses.unfree;`
2. Use the open source code package as the default
3. Create a wiki page explaining the difference

I guess I could help with some of these (the wiki seems easier for me as I haven't contributed to nixpkgs so far).
Of course, this is a suggestion and could be done differently:)

From: "jarppiko" <jarppiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clamav: clamdscan.service: Main process exited, code=exited, status=2/INVALIDARGUMENT when scanning Not supported file type
Date: Sun, 08 Nov 2026 14:23:36 +0000
Message-ID: <560149.c6722661632@nixpkgs.nixlore.dev>
In-Reply-To: <560149@nixpkgs.nixlore.dev>
References: <560149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560149#issuecomment-6722661632
X-GitHub-Login: jarppiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @BlastboomStrice , 

I installed `clamav` too and bumbed into the same issue. 

`man clamdscan` says that `clamdscan` returns `2` if there was an error such as non-supported filetype. 

```
Return Codes
0 : No virus found.

1 : Virus(es) found.
2 : An error occured.
```

While `clamdscan` logs these are warnings, those are counted as "errors" in the end summary. 

I think the only option here is to declare `2` as a Systemd `SuccessExitStatus` as defined in [systemd.service](https://www.man7.org/linux/man-pages/man5/systemd.service.5.html) man page.

```nix
systemd.services.clamdscan.serviceConfig.SuccessExitStatus = [ 2 ];
```

From: "shielded-nate" <shielded-nate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bash
Date: Sat, 30 Aug 2025 14:05:30 +0000
Message-ID: <429953.c3239288947@nixpkgs.nixlore.dev>
In-Reply-To: <429953@nixpkgs.nixlore.dev>
References: <429953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429953#issuecomment-3239288947
X-GitHub-Login: shielded-nate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, here's why my hash is different:
```
$ cat ./bash-5.3-old.tar.gz
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>404 Not Found</title>
<style type="text/css"><!--
body { background-color: white; color: black; font-family: 'Comic Sans MS', 'Chalkboard SE', 'Comic Neue', sans-serif; }
hr { border: 0; border-bottom: 1px dashed; }
@media (prefers-color-scheme: dark) {
body { background-color: #1E1F21; color: #EEEFF1; }
a { color: #BAD7FF; }
}
--></style>
</head>
<body>
<h1>404 Not Found</h1>
<hr>
<address>OpenBSD httpd</address>
</body>
</html>
```
So did @jackwilsdon just fetch a different mirror's URL and luck out on timing that it hadn't received the bash dev's new push? -and then I missed that timing window?

I'd really like to learn more of this after-the-fact forensics on hash failures, because I'm highly allergic to software in my supply chain getting silently patched and I want to leverage nix to protect me from that to some degree.

BTW- a `nix flake update` has moved me past that hash failure (to my own flake issues) so just pointing out the updated hash has rolled out to `github:NixOS/nixpkgs/nixpkgs-unstable`, so I believe this ticket is resolved.

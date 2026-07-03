From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix forceSSL sending text/html Content-Type on redirect
Date: Fri, 03 Jul 2026 16:24:00 +0000
Message-ID: <508411.r4627084094@nixpkgs.nixlore.dev>
In-Reply-To: <508411@nixpkgs.nixlore.dev>
References: <508411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508411#pullrequestreview-4627084094
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From what I can see this would actually be an RFC violation:

by default, `forceSSL = true` will return
```
<html>
<head><title>301 Moved Permanently</title></head>
<body>
<center><h1>301 Moved Permanently</h1></center>
<hr><center>nginx</center>
</body>
</html>
```
with `Location: https://<host>/`. So `text/html` is actually correct for the response.

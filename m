From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot: TLS handshake fails, not allowing AssetLib use
Date: Mon, 27 Oct 2025 12:16:03 +0000
Message-ID: <454608.c3450986999@nixpkgs.nixlore.dev>
In-Reply-To: <454608@nixpkgs.nixlore.dev>
References: <454608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454608#issuecomment-3450986999
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a real solution until the actual bug gets fixed but please try:

1. Download the ca-certificates.crt in thirdparty/certs/ in the repo to somewhere in your home directory
2. edit the .config/godot/editor_settings-4.5.tres
```
network/tls/editor_tls_certificates = "False"
```
into
```
network/tls/editor_tls_certificates = "path/to/ca-certificates.crt"
```
Path is relative to your home directory

## Edit

```
network/tls/editor_tls_certificates = "/etc/ssl/certs/ca-certificates.crt"
```
Work too, downloading manually is unnecessary

## Edit 2
```
network/tls/editor_tls_certificates = ""
```
Even this works, which seems to be the default. 

I built Godot 4.6 from master branch myself this morning to trace this issue. It seems to be no longer a case for the master branch, might be related [this PR](https://github.com/godotengine/godot/pull/111845)

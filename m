From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: add rdf-12 feature
Date: Thu, 08 Jan 2026 18:00:46 +0000
Message-ID: <478130.c3725027256@nixpkgs.nixlore.dev>
In-Reply-To: <478130@nixpkgs.nixlore.dev>
References: <478130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478130#issuecomment-3725027256
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been experimenting with the RDF 1.2 features and they seem to be working properly:
```console
$ echo '@prefix : <http://example.com/>. <<:a :b :c>> :d :e.' | ./result/bin/oxigraph convert --from-format ttl --to-format nt
_:a397acd0c9d412f79a921debfb146715 <http://www.w3.org/1999/02/22-rdf-syntax-ns#reifies> <<( <http://example.com/a> <http://example.com/b> <http://example.com/c> )>> .
_:a397acd0c9d412f79a921debfb146715 <http://example.com/d> <http://example.com/e> .
```

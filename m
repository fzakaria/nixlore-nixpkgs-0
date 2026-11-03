From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libxml2: "Resource limit exceeded: Text node too long, try XML_PARSE_HUGE"
Date: Tue, 03 Nov 2026 12:54:02 +0000
Message-ID: <582634.c6604309203@nixpkgs.nixlore.dev>
In-Reply-To: <582634@nixpkgs.nixlore.dev>
References: <582634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582634#issuecomment-6604309203
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected. Users of libxml2 should pass `XML_PARSE_HUGE` option to raise the limit to [10 GB](https://gitlab.gnome.org/GNOME/libxml2/-/blob/2034036d2e8d5f1eac8302aa477ff563aa4670c6/include/libxml/parserInternals.h#L55).

Unfortunately, this means updating every consumer. Please request it in https://github.com/xmlstarlet/xmlstarlet

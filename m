From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Sat, 20 Sep 2025 16:03:55 +0000
Message-ID: <435914.c3315073421@nixpkgs.nixlore.dev>
In-Reply-To: <435914@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#issuecomment-3315073421
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If necessary, quictls can be replaced with wolfSSL, BoringSSL, aws-lc or libressl.

From reading the curl `configure.ac`, It seems like these would require switching the main TLS library used by curl; it cannot use ngtcp2 + AWS‐LC for HTTP/3 while using OpenSSL for everything else, say.

So this would be a question of changing the default TLS library used by curl in general. GnuTLS we would rather get rid of as much as possible, LibreSSL lags behind OpenSSL these days, BoringSSL comes with no stability promises and is disclaimed by its upstream as unsuitable for general‐purpose use. The only palatable options would seem to be wolfSSL or AWS‐LC. AWS‐LC is in the OpenSSL fork family and already moderately load‐bearing for Rust stuff, so likely to be the most viable choice here.

Still, though, I am sceptical we would want to make that switch when we use OpenSSL so extensively anyway. curl and nghttp2 are the only consumers of our ngtcp2 package and curl seems to prefer the ngtcp2 + OpenSSL combination. It’s also the only option they’re giving [CodeQL coverage in CI](https://github.com/curl/curl/pull/18557), for instance. I think the choice here is clear if we want to enable HTTP/3 support by default, which I think we do.

(After writing this, I see that it appears the CMake build of curl can support multiple TLS libraries, but [it is explicitly not supported with HTTP/3](https://github.com/curl/curl/blob/e2d3b832445a05ed2e590fa5a40b0914f932bc42/docs/INSTALL.md#multissl-and-http3). Even if it was, I’m not sure we’d want two of them in the closure with the attendant additional security exposure, and we don’t use the CMake build of curl anyway.)

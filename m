From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: add missing test input
Date: Sun, 19 Oct 2025 11:00:41 +0000
Message-ID: <453163.c3419574196@nixpkgs.nixlore.dev>
In-Reply-To: <453163@nixpkgs.nixlore.dev>
References: <453163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453163#issuecomment-3419574196
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a greater regression since a bunch of my other go packages have broken with cert issues & they don't seem to run the `hostname` binary.

* [cosign@hydra](https://hydra.nixos.org/build/310208223/nixlog/2)
* [spiffe@hydra](https://hydra.nixos.org/build/310152628/nixlog/2)
* [fulcio@hydra](https://hydra.nixos.org/build/309836420/nixlog/2)

> go1.25.3 (released 2025-10-13) includes fixes to the crypto/x509 package. See the [Go 1.25.3 milestone](https://github.com/golang/go/issues?q=milestone%3AGo1.25.3+label%3ACherryPickApproved) on our issue tracker for details.

https://github.com/golang/go/issues/75861

---

Running `golang:1.25.2` container, cloning grype, switching to `v0.100.0`, `mv /usr/bin/hostname{,old}`, run `./grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh` if you'd like to see hostname fail & `openssl x509 -noout -text -in server.crt` to see the cert with just `CN=.local`
You should end up with the issue.


On `1.25.3` it works again.

```
=== RUN   Test_defaultHTTPClientHasCert
=== RUN   Test_defaultHTTPClientHasCert/no_custom_cert_should_use_default_system_root_certs
=== RUN   Test_defaultHTTPClientHasCert/should_use_single_custom_cert
    curator_test.go:136: Generating Key/Cert Fixture
    curator_test.go:164: out: ./generate-x509-cert-pair.sh
    curator_test.go:164: err: ++ hostname
    curator_test.go:164: err: ++ sed 's/['\'''\'']/'\''/g'
    curator_test.go:164: err: ++ sed 's/[^a-zA-Z0-9.-]/-/g'
    curator_test.go:164: err: + HOSTNAME=fb6398ea7a27
    curator_test.go:164: err: + openssl genrsa -out server.key 2048
    curator_test.go:164: err: + openssl req -new -x509 -sha256 -key server.key -out server.crt -days 3650 -reqexts SAN -extensions SAN -config /dev/fd/63 -subj /C=US/ST=Test/L=Test/O=Test/CN=fb6398ea7a27.local
    curator_test.go:164: err: ++ cat /etc/ssl/openssl.cnf /dev/fd/63
    curator_test.go:164: err: +++ printf '[SAN]\nsubjectAltName=DNS:fb6398ea7a27.local'
--- PASS: Test_defaultHTTPClientHasCert (0.20s)
    --- PASS: Test_defaultHTTPClientHasCert/no_custom_cert_should_use_default_system_root_certs (0.00s)
    --- PASS: Test_defaultHTTPClientHasCert/should_use_single_custom_cert (0.20s)
PASS
ok  	github.com/anchore/grype/grype/db/v5/distribution	0.237s
```

if it works in the container on `1.25.2` you may have an existing copy of `server.key` and `server.cert` with a hostname before moving the utility

`rm ./grype/db/v5/distribution/test-fixtures/tls/server.{crt,key}` then `go test -run Test_defaultHTTPClientHasCert ./... -v -count=1` should be enough to force it.

If we can include 1.25.3 in staging-next that'd be ideal.

---

That's not to say I'm against providing hostname to the checkphase too since we might match upstream better & they could add `-o pipefail` to their script which would cause this to break.

I'll add this post as a standalone comment for now & once discussed happy to throw an approval on here :)

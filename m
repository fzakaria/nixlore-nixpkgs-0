From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.niquests: fix build on darwin
Date: Sat, 07 Mar 2026 03:31:10 +0000
Message-ID: <497310.c4015424413@nixpkgs.nixlore.dev>
In-Reply-To: <497310@nixpkgs.nixlore.dev>
References: <497310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497310#issuecomment-4015424413
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497310`
Commit: `065c50d1b83fe0184dff2cfe5e297a0fe4618a02`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- calendar-cli
- calendar-cli.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python314Packages.caldav
- python314Packages.caldav.dist

  :white_check_mark: 4 packages built:

- python313Packages.niquests
- python313Packages.niquests.dist
- python314Packages.niquests
- python314Packages.niquests.dist

---

Error logs: `aarch64-darwin`

python313Packages.caldav
<pre>        if self._max_tolerable_delay_for_upgrade is not None:
            backup_timeout = self.timeout
            self.timeout = self._max_tolerable_delay_for_upgrade

        # it may be required to send some initial data, aka. magic header (PRI * HTTP/2..)
        try:
&gt;           sock = self._resolver.create_connection(
                (self._dns_host, self.port or self.default_port),
                self.timeout,
                source_address=self.source_address,
                socket_options=self.socket_options,
                socket_kind=self.socket_kind,
                quic_upgrade_via_dns_rr=self.scheme == &quot;https&quot;
                and HttpVersion.h3 not in self._disabled_svn
                and self.socket_kind != socket.SOCK_DGRAM,
                timing_hook=lambda _: setattr(self, &quot;_connect_timings&quot;, _),
                default_socket_family=self._socket_family,
            )

/nix/store/42w5wm1w8w8ppp9dgpdf7l9cg5aznxgc-python3.13-urllib3-future-2.16.900/lib/python3.13/site-packages/urllib3_future/connection.py:225: </pre>

python314Packages.caldav
<pre>            # it will also try to release it and we&#x27;ll have a double-release
            # mess.
            response_conn = conn if not release_conn else None

            # Make the request on the HTTPConnection object
&gt;           response = self._make_request(  # type: ignore[call-overload,misc]
                conn,
                method,
                url,
                body=body,
                headers=headers,
                retries=retries,
                timeout=timeout_obj,
                chunked=chunked,
                response_conn=response_conn,
                preload_content=preload_content,
                decode_content=decode_content,
                enforce_content_length=True,
                on_post_connection=on_post_connection,
                on_upload_body=on_upload_body,</pre>

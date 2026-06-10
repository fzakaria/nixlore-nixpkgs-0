From: "defewit" <defewit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.tailscale.serve: cannot configure HTTPS (TLS termination), only plain HTTP/TCP
Date: Wed, 10 Jun 2026 01:53:33 +0000
Message-ID: <530174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530174
X-GitHub-Login: defewit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `services.tailscale.serve` module uses `tailscale serve set-config --all` with a JSON config file. The endpoint format only accepts `tcp:<port>` keys, which map to `HTTP: true` in tailscale — plain HTTP forwarding with **no TLS termination**.

The foreground command `tailscale serve --bg --service=svc:foo --https=443 http://127.0.0.1:3000` correctly sets `HTTPS: true` (tailscale terminates TLS). There is no way to express this in the module.

### Steps to reproduce
```nix
services.tailscale.serve = {
  enable = true;
  services.myapp = {
    endpoints."tcp:443" = "http://127.0.0.1:3000";
  };
};
```
Then check `tailscale serve status --json`:
```json
"TCP": { "443": { "HTTP": true } }
```
Compare to the working foreground command approach:
```
tailscale serve --bg --service=svc:myapp --https=443 http://127.0.0.1:3000
```
Which produces:
```json
"TCP": { "443": { "HTTPS": true } }
```
### Expected behavior

A way to configure the module so tailscale terminates TLS on the frontend and proxies to an HTTP backend — equivalent to `tailscale serve --https=443`.

### Additional context

Tested on tailscale 1.96.5. Attempting to use `https:443` or `tls:443` as endpoint keys is rejected by tailscale (`proto name "https" not known`). The limitation appears to be in tailscale's config file format (v0.0.1), where `tcp:<port>` endpoints cannot express frontend TLS termination. The module may need to support an alternative mechanism or the config format needs extending upstream.

### Workaround

Use a hand-rolled systemd oneshot service that runs the foreground command:
```nix
systemd.services.myapp-tailnet = {
  description = "Expose myapp through Tailscale serve";
  after = [ "tailscaled.service" ];
  wants = [ "tailscaled.service" ];
  wantedBy = [ "multi-user.target" ];
  path = [ pkgs.tailscale ];
  serviceConfig = {
    Type = "oneshot";
    RemainAfterExit = true;
    Restart = "on-failure";
    RestartSec = "2s";
  };
  script = ''
    tailscale serve --yes --bg --service=svc:myapp --https=443 http://127.0.0.1:3000
  '';
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530174

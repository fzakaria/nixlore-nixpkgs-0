From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: add containerdConfigTemplateV3 option
Date: Sat, 31 Oct 2026 22:35:50 +0000
Message-ID: <566534.rc4433552819@nixpkgs.nixlore.dev>
In-Reply-To: <566534.patch.d54cfc6eafce@nixpkgs.nixlore.dev>
References: <566534@nixpkgs.nixlore.dev> <566534.patch.d54cfc6eafce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566534#discussion_r4433552819
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/configuration.nix b/nixos/tests/rancher/configuration.nix
> @@ -85,6 +94,19 @@ in
> [...]
> +        machine.succeed("systemctl restart ${serviceName}")
> +        machine.wait_for_unit("${serviceName}")
> +        out=machine.succeed("cat /var/lib/rancher/${rancherDistro}/agent/etc/containerd/config-v3.toml.tmpl")
> +        t.assertIn("MAGIC V3 COMMENT", out, "the containerd version 3 config template does not contain the magic comment")
> +        # the rendered config is the version 3 format, contains the magic comment, and ignores the
> +        # version 2 template
> +        machine.wait_until_succeeds("grep -q 'MAGIC V3 COMMENT' /var/lib/rancher/${rancherDistro}/agent/etc/containerd/config.toml")
> +        out=machine.succeed("cat /var/lib/rancher/${rancherDistro}/agent/etc/containerd/config.toml")

```suggestion
        out=machine.succeed("cat /var/lib/rancher/${rancherDistro}/agent/etc/containerd/config.toml")
        t.assertIn("MAGIC V3 COMMENT", out, "the rendered containerd version 3 config does not contain the magic comment")

```

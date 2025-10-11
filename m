From: "guiguid" <guiguid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: Support Community Nodes in the n8n Module
Date: Sat, 11 Oct 2025 08:15:50 +0000
Message-ID: <435198.c3393054068@nixpkgs.nixlore.dev>
In-Reply-To: <435198@nixpkgs.nixlore.dev>
References: <435198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435198#issuecomment-3393054068
X-GitHub-Login: guiguid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also use this workaround :
```nix
  #https://github.com/jhakonen/nixos-config/blob/71e3518c15bbb0e26029adb66363b93ae08b614b/modules/features/n8n.nix#L21
  systemd.services.n8n.serviceConfig.ExecStartPre = pkgs.writeShellScript "n8n-pre-start.sh" ''
    set -euo pipefail

    mkdir -p "$N8N_USER_FOLDER"/.n8n/nodes
    pushd "$N8N_USER_FOLDER"/.n8n/nodes
      ${pkgs.nodejs}/bin/npm install -y ${lib.escapeShellArgs [
      "n8n-nodes-imap-enhanced"
    ]}
    popd
  '';
```

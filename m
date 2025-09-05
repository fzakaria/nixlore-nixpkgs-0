From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: ovpn-dco
Date: Fri, 05 Sep 2025 16:33:36 +0000
Message-ID: <440466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440466
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

how can I assign the "ovpn" module the nickname "ovpn-dco"? openvpn3 requires "ovpn-dco", but "ovpn" is assembled and loaded. we only managed to find out that there is no direct way in nixos...
```
  boot.kernelModules = [ "ovpn" ];
  boot.extraModprobeConfig = ''
    options kvm_amd nested=1
    alias ovpn-dco ovpn
  '';
```
```
 lsmod | grep ovpn
ovpn                  110592  0
ip6_udp_tunnel         16384  1 ovpn
udp_tunnel             32768  1 ovpn
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440466

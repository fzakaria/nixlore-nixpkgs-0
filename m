From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 13 Oct 2026 12:44:55 +0000
Message-ID: <535319.c6145838736@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-6145838736
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,

I receive the following errors from crowdsec.service on commit rev `b471c3e0f11792ba1e968df28f054e2bcd8cf6ba`:
```log
2026-10-13 14:35:14.657 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'http_path_traversal.txt' (type:string) not found in expr library" 
2026-10-13 14:35:14.657 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'jira_cve_2021-26086.txt' (type:string) not found in expr library" 
2026-10-13 14:35:14.657 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'log4j2_cve_2021_44228.txt' (type:string) not found in expr library" 
2026-10-13 14:35:14.657 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'xss_probe_patterns.txt' (type:string) not found in expr library" 
2026-10-13 14:35:14.657 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'sqli_probe_patterns.txt' (type:string) not found in expr library" 
2026-10-13 14:35:14.657 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'backdoors.txt' (type:string) not found in expr library" 
2026-10-13 14:35:14.656 error time="2026-10-13T14:35:14+02:00" level=error msg="expr library : (map[string][]string) {\n}\n" 
2026-10-13 14:35:14.656 error time="2026-10-13T14:35:14+02:00" level=error msg="expr library : (map[string][]string) {\n}\n" 
2026-10-13 14:35:14.656 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'sensitive_data.txt' (type:string) not found in expr library" 
2026-10-13 14:35:14.656 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'backdoors.txt' (type:string) not found in expr library" 
2026-10-13 14:35:14.656 error time="2026-10-13T14:35:14+02:00" level=error msg="expr library : (map[string][]string) {\n}\n" 
2026-10-13 14:35:14.656 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'log4j2_cve_2021_44228.txt' (type:string) not found in expr library" 
2026-10-13 14:35:14.539 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'sqli_probe_patterns.txt' (type:string) not found in expr library" 
2026-10-13 14:35:14.539 error time="2026-10-13T14:35:14+02:00" level=error msg="expr library : (map[string][]string) {\n}\n" 
2026-10-13 14:35:14.539 error time="2026-10-13T14:35:14+02:00" level=error msg="file 'backdoors.txt' (type:string) not found in expr library" 
...
```

I've tried to resolve this by running `sudo cscli hub update` but the same errors occures as before. I think something might be wrong with the file permissions and I cannot directly resolve it as the service unit runs as `DynamicUser=yes`.

If I use the newest commit the rebuild fails.
```log
error: path '«github:TornaxO7/nixpkgs/a0b9abad9fc7398082113a4dbb072aeb5dd9ff56?narHash=sha256-x9RLc2knBJX1XwPaQM64KYw/ydwB0bMPLaeQeosmSn8%3D»/nixos/modules/services/security/crowdsec.nix' does not exist
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."l14m-server-1".config.system.build.nixos-rebuild' --no-link' returned non-zero exit status 1.
```

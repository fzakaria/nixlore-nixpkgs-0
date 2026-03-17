From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] triangle: init at 1.6 and octavePackages.femoctave: init at 2.1.8
Date: Tue, 17 Mar 2026 16:00:42 +0000
Message-ID: <499569.c4076093273@nixpkgs.nixlore.dev>
In-Reply-To: <499569@nixpkgs.nixlore.dev>
References: <499569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499569#issuecomment-4076093273
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downloaded femoctave down and ran some of their examples at random.
Is that okay?
```
nix shell --impure --expr 'with import ./. {}; (pkgs.octave.override{enableQt = true;}).withPackages (p: with p; [ femoctave ])' --command octave --eval "pkg load femoctave; run FEMoctave-v.2.1.8/doc/Examples/Beam/BeamNonlinear1DDynamic.m; pause"
```
https://github.com/user-attachments/assets/39dffcfe-dd69-4cb9-a100-5359a9a37224
```
❯ nix shell --impure --expr 'with import ./. {}; (pkgs.octave.override{enableQt = true;}).withPackages (p: with p; [ femoctave ])' --command octave --eval "pkg load femoctave; run FEMoctave-v.2.1.8/doc/Examples/Keller/Keller.m; pause"
max(abs(phi)) = 0.13357, max(abs(RHS)) = 0.393469
max(abs(phi)) = 0.00160065, max(abs(RHS)) = 0.0056355
max(abs(phi)) = 5.76224e-06, max(abs(RHS)) = 0.000794755
max(abs(phi)) = 6.29224e-06, max(abs(RHS)) = 0.000790055
RMS_difference = 2.8789e-05
```
https://github.com/user-attachments/assets/1362ae81-5e98-487e-a51f-dedbad5e2dbb
```
nix shell --impure --expr 'with import ./. {}; (pkgs.octave.override{enableQt = true;}).withPackages (p: with p; [ femoctave ])' --command octave --eval "pkg load femoctave; run FEMoctave-v.2.1.8/doc/Examples/SaltLakeCity2Zuerich/SaltLakeCity2Zuerich.m; pause"
Iteration 1: L = 9510.058645 km
Iteration 2: L = 8532.915369 km
Iteration 3: L = 8491.805282 km
Iteration 4: L = 8485.252338 km
Iteration 5: L = 8483.738234 km
```
https://github.com/user-attachments/assets/f65d4ddc-3345-4525-99bf-c47694560cd4

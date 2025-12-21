From: "kalvinarts" <kalvinarts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm: Memory access fault on Strix Halo AMD RYZEN AI MAX+ 395 w/ Radeon 8060S (GFX1151)
Date: Sun, 21 Dec 2025 13:19:10 +0000
Message-ID: <472876.c3678789830@nixpkgs.nixlore.dev>
In-Reply-To: <472876@nixpkgs.nixlore.dev>
References: <472876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472876#issuecomment-3678789830
X-GitHub-Login: kalvinarts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried to revert amdgpu firmware? https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/810
>
> I tried this script on my PC (with firmware reverted), it gives this error:
>
> ```
> Model moved to device cuda
> DummyNet(
>   (fc1): Linear(in_features=10, out_features=5, bias=True)
>   (fc2): Linear(in_features=5, out_features=1, bias=True)
> )
> Traceback (most recent call last):
>   File "/home/chn/Desktop/aaa/net.py", line 41, in <module>
>     output = model(dummy_input)
>   File "/nix/store/348ypszb78myhm7zyzbj3gyydll6mr6r-python3-3.13.9-env/lib/python3.13/site-packages/torch/nn/modules/module.py", line 1775, in _wrapped_call_impl
>     return self._call_impl(*args, **kwargs)
>            ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
>   File "/nix/store/348ypszb78myhm7zyzbj3gyydll6mr6r-python3-3.13.9-env/lib/python3.13/site-packages/torch/nn/modules/module.py", line 1786, in _call_impl
>     return forward_call(*args, **kwargs)
>   File "/home/chn/Desktop/aaa/net.py", line 13, in forward
>     x = F.relu(self.fc1(x))
>                ~~~~~~~~^^^
>   File "/nix/store/348ypszb78myhm7zyzbj3gyydll6mr6r-python3-3.13.9-env/lib/python3.13/site-packages/torch/nn/modules/module.py", line 1775, in _wrapped_call_impl
>     return self._call_impl(*args, **kwargs)
>            ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
>   File "/nix/store/348ypszb78myhm7zyzbj3gyydll6mr6r-python3-3.13.9-env/lib/python3.13/site-packages/torch/nn/modules/module.py", line 1786, in _call_impl
>     return forward_call(*args, **kwargs)
>   File "/nix/store/348ypszb78myhm7zyzbj3gyydll6mr6r-python3-3.13.9-env/lib/python3.13/site-packages/torch/nn/modules/linear.py", line 134, in forward
>     return F.linear(input, self.weight, self.bias)
>            ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> RuntimeError: Expected all tensors to be on the same device, but got mat1 is on cpu, different from other tensors on cuda:0 (when checking argument in method wrapper_CUDA_addmm)
> ```
I did not. I try to keep my system as "standard" as I can.  I also did not try to use the 7.1 rocm patch that is currently in development.

It seems you get a totally different error but the model is correctly moved to the gpu. When I used the CPU I didn't got any errors.

This is the output  when using `model.to("cpu")`:
```
Model moved to device cpu
DummyNet(
  (fc1): Linear(in_features=10, out_features=5, bias=True)
  (fc2): Linear(in_features=5, out_features=1, bias=True)
)
Output shape: torch.Size([1, 1])
```
